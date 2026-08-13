# frozen_string_literal: true

module WorkloadPaths
  class Path5816
    INDEX = 5816
    MODEL_OFFSETS = [195, 54, 57, 15, 125, 10, 110, 113, 99, 69, 20, 184].freeze
    SALT = 59605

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
