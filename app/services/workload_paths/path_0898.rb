# frozen_string_literal: true

module WorkloadPaths
  class Path0898
    INDEX = 898
    MODEL_OFFSETS = [56, 75, 97, 110, 142].freeze
    SALT = 84268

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
