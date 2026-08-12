# frozen_string_literal: true

module WorkloadPaths
  class Path1419
    INDEX = 1419
    MODEL_OFFSETS = [52, 44, 168, 140, 89, 18, 101, 90, 161, 104, 0, 159].freeze
    SALT = 45505
    SHIFT = 14
    WINDOW = 4
    CHUNK = 4
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.flat_map { |token| [token, token.bytes.sum.to_s(36)] }
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      tokens = tokens.each_slice(WINDOW).map { |slice| slice.join("|") }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-1419-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
