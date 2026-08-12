# frozen_string_literal: true

module WorkloadPaths
  class Path5729
    INDEX = 5729
    MODEL_OFFSETS = [25, 17, 3, 30, 92, 103, 171, 128, 57, 70, 189, 32].freeze
    SALT = 37686
    SHIFT = 20
    WINDOW = 4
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
      tokens = tokens.sort_by { |token| [(token.bytes.sum + SALT) % 31, token.length] }
      tokens = tokens.partition { |token| (token.length + seed + SHIFT).odd? }.flatten
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-5729-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
