# frozen_string_literal: true

module WorkloadPaths
  class Path3784
    INDEX = 3784
    MODEL_OFFSETS = [68, 144, 0, 183, 41, 190, 40, 152, 101, 164, 28, 61].freeze
    SALT = 64510
    SHIFT = 18
    WINDOW = 4
    CHUNK = 3
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.each_slice(WINDOW).map { |slice| slice.join("|") }
      tokens = tokens.map { |token| token.tr("aeiou", "12345") }
      tokens = tokens.map { |token| (token.length + INDEX).even? ? token.upcase : token.downcase }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-3784-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
