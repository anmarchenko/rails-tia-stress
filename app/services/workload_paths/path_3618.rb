# frozen_string_literal: true

module WorkloadPaths
  class Path3618
    INDEX = 3618
    MODEL_OFFSETS = [140, 27, 17, 57, 84, 158, 10, 61, 56, 146, 176, 186].freeze
    SALT = 27001
    SHIFT = 6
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
      tokens = tokens.partition { |token| (token.length + seed + SHIFT).odd? }.flatten
      tokens = tokens.flat_map { |token| [token, token.bytes.sum.to_s(36)] }
      tokens = tokens.each_slice(WINDOW).map { |slice| slice.join("|") }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-3618-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
