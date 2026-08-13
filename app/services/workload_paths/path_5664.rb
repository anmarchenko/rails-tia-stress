# frozen_string_literal: true

module WorkloadPaths
  class Path5664
    INDEX = 5664
    MODEL_OFFSETS = [198, 76, 182, 91, 69, 107, 112, 108, 46, 63].freeze
    SALT = 32901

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
