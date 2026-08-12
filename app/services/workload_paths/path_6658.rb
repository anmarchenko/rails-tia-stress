# frozen_string_literal: true

module WorkloadPaths
  class Path6658
    INDEX = 6658
    MODEL_OFFSETS = [197, 188, 53, 101, 74, 57, 0, 24, 98, 169].freeze
    SALT = 20843
    SHIFT = 12
    WINDOW = 3
    CHUNK = 3
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.map { |token| (token.length + INDEX).even? ? token.upcase : token.downcase }
      tokens = tokens.each_slice(WINDOW).map { |slice| slice.join("|") }
      tokens = tokens.map { |token| token.tr("aeiou", "12345") }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-6658-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
