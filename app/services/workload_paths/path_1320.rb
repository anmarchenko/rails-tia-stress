# frozen_string_literal: true

module WorkloadPaths
  class Path1320
    INDEX = 1320
    MODEL_OFFSETS = [43, 119, 167, 197, 26, 158, 116, 159, 23, 53, 168].freeze
    SALT = 15458
    SHIFT = 6
    WINDOW = 3
    CHUNK = 5
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.map { |token| (token.length + INDEX).even? ? token.upcase : token.downcase }
      tokens = tokens.map { |token| token.tr("aeiou", "12345") }
      tokens = tokens.each_slice(WINDOW).map { |slice| slice.join("|") }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-1320-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
