# frozen_string_literal: true

module WorkloadPaths
  class Path0666
    INDEX = 666
    MODEL_OFFSETS = [154, 28, 136, 187, 65, 39, 53, 162, 49].freeze
    SALT = 35626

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
