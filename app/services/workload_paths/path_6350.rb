# frozen_string_literal: true

module WorkloadPaths
  class Path6350
    INDEX = 6350
    MODEL_OFFSETS = [160, 138, 149, 65, 112, 183, 60, 163, 174, 107, 126].freeze
    SALT = 60206
    SHIFT = 5
    WINDOW = 2
    CHUNK = 5
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.each_slice(WINDOW).map { |slice| slice.join("|") }
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      tokens = tokens.partition { |token| (token.length + seed + SHIFT).odd? }.flatten
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-6350-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
