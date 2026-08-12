# frozen_string_literal: true

module WorkloadPaths
  class Path0191
    INDEX = 191
    MODEL_OFFSETS = [190, 126, 147, 68, 99, 39, 172, 0, 103, 188, 83].freeze
    SALT = 87791
    SHIFT = 3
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
      tokens = tokens.map { |token| token.scan(/.{1,#{CHUNK}}/).join("-") }
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      tokens = tokens.flat_map { |token| [token, token.bytes.sum.to_s(36)] }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-0191-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
