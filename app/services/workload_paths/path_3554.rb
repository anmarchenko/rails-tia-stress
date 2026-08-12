# frozen_string_literal: true

module WorkloadPaths
  class Path3554
    INDEX = 3554
    MODEL_OFFSETS = [186, 198, 158, 142, 1, 164, 92, 29, 127, 153, 74].freeze
    SALT = 76776
    SHIFT = 23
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
      tokens = tokens.map { |token| token.scan(/.{1,#{CHUNK}}/).join("-") }
      tokens = tokens.flat_map { |token| [token, token.bytes.sum.to_s(36)] }
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-3554-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
