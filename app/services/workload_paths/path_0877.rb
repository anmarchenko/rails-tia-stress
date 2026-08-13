# frozen_string_literal: true

module WorkloadPaths
  class Path0877
    INDEX = 877
    MODEL_OFFSETS = [85, 43, 192, 76, 101, 142].freeze
    SALT = 76454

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
