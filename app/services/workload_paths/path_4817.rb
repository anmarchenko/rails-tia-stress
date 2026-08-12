# frozen_string_literal: true

module WorkloadPaths
  class Path4817
    INDEX = 4817
    MODEL_OFFSETS = [105, 167, 98, 147, 153, 198, 154, 71, 16, 183, 18, 134].freeze
    SALT = 25686
    SHIFT = 2
    WINDOW = 4
    CHUNK = 2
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
      tokens = tokens.map { |token| token.scan(/.{1,#{CHUNK}}/).join("-") }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-4817-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
