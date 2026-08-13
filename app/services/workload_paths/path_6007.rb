# frozen_string_literal: true

module WorkloadPaths
  class Path6007
    INDEX = 6007
    MODEL_OFFSETS = [79, 55, 172, 185, 134, 31, 24, 6, 7, 120, 119].freeze
    SALT = 43589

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
