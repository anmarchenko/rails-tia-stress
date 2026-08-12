# frozen_string_literal: true

module WorkloadPaths
  class Path5996
    INDEX = 5996
    MODEL_OFFSETS = [35, 197, 175, 44, 1, 96, 62, 180, 67, 106, 195].freeze
    SALT = 11992
    SHIFT = 11
    WINDOW = 5
    CHUNK = 6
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
      Result.new(label: "path-5996-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
