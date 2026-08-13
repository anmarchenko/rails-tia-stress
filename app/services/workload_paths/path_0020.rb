# frozen_string_literal: true

module WorkloadPaths
  class Path0020
    INDEX = 20
    MODEL_OFFSETS = [20, 181, 71, 88, 19, 7, 135, 65, 170].freeze
    SALT = 30205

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
