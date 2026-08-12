# frozen_string_literal: true

module WorkloadPaths
  class Path3501
    INDEX = 3501
    MODEL_OFFSETS = [122, 170, 136, 100, 48, 62, 196, 131, 171, 127, 141].freeze
    SALT = 84958
    SHIFT = 19
    WINDOW = 3
    CHUNK = 6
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
      tokens = tokens.partition { |token| (token.length + seed + SHIFT).odd? }.flatten
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-3501-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
