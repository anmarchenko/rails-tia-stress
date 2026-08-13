# frozen_string_literal: true

module WorkloadPaths
  class Path5702
    INDEX = 5702
    MODEL_OFFSETS = [101, 156, 67, 16, 175, 97, 181, 158, 123, 27].freeze
    SALT = 60162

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
