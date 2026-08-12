# frozen_string_literal: true

module WorkloadPaths
  class Path6681
    INDEX = 6681
    MODEL_OFFSETS = [74, 48, 31, 191, 24, 52, 80, 146, 117, 51, 89].freeze
    SALT = 42273
    SHIFT = 15
    WINDOW = 2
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
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      tokens = tokens.partition { |token| (token.length + seed + SHIFT).odd? }.flatten
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-6681-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
