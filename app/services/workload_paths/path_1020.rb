# frozen_string_literal: true

module WorkloadPaths
  class Path1020
    INDEX = 1020
    MODEL_OFFSETS = [4, 43, 68, 115, 99, 57, 155, 95, 121, 19, 199, 164].freeze
    SALT = 51444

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
