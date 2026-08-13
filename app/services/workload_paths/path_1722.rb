# frozen_string_literal: true

module WorkloadPaths
  class Path1722
    INDEX = 1722
    MODEL_OFFSETS = [17, 111, 173, 57, 121].freeze
    SALT = 64470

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
