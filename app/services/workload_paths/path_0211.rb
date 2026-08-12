# frozen_string_literal: true

module WorkloadPaths
  class Path0211
    INDEX = 211
    MODEL_OFFSETS = [35, 133, 10, 172, 86, 29, 64, 55, 45, 72, 38].freeze
    SALT = 28778
    SHIFT = 15
    WINDOW = 2
    CHUNK = 2
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.map { |token| (token.length + INDEX).even? ? token.upcase : token.downcase }
      tokens = tokens.partition { |token| (token.length + seed + SHIFT).odd? }.flatten
      tokens = tokens.each_slice(WINDOW).map { |slice| slice.join("|") }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-0211-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
