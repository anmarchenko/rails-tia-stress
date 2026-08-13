# frozen_string_literal: true

module WorkloadPaths
  class Path5335
    INDEX = 5335
    MODEL_OFFSETS = [32, 91, 113, 134, 45, 35, 158, 52].freeze
    SALT = 78687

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
