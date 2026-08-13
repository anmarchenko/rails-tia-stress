# frozen_string_literal: true

module WorkloadPaths
  class Path5175
    INDEX = 5175
    MODEL_OFFSETS = [111, 68, 174, 98, 93].freeze
    SALT = 97505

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
