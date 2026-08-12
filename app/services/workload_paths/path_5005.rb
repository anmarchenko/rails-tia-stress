# frozen_string_literal: true

module WorkloadPaths
  class Path5005
    INDEX = 5005
    MODEL_OFFSETS = [26, 100, 70, 4, 98, 115, 143, 81, 148, 46, 27].freeze
    SALT = 17014
    SHIFT = 21
    WINDOW = 5
    CHUNK = 5
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.map { |token| (token.length + INDEX).even? ? token.upcase : token.downcase }
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      tokens = tokens.flat_map { |token| [token, token.bytes.sum.to_s(36)] }
      tokens = tokens.map { |token| token.scan(/.{1,#{CHUNK}}/).join("-") }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-5005-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
