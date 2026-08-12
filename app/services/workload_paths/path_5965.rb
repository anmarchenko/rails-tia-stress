# frozen_string_literal: true

module WorkloadPaths
  class Path5965
    INDEX = 5965
    MODEL_OFFSETS = [101, 86, 139, 164, 163, 151, 4, 81, 51, 166].freeze
    SALT = 74490
    SHIFT = 10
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
      tokens = tokens.partition { |token| (token.length + seed + SHIFT).odd? }.flatten
      tokens = tokens.sort_by { |token| [(token.bytes.sum + SALT) % 31, token.length] }
      tokens = tokens.each_slice(WINDOW).map { |slice| slice.join("|") }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-5965-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
