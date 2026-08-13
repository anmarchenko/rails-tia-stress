# frozen_string_literal: true

module WorkloadPaths
  class Path0189
    INDEX = 189
    MODEL_OFFSETS = [98, 188, 3, 97, 34, 82, 100, 103, 160, 117].freeze
    SALT = 27659

    def self.call(records_by_model, seed)
      score = MODEL_OFFSETS.sum do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.sequence + record.name.length + record.category.length
      end
      score + (seed * INDEX + SALT) % 997
    end

  end
end
