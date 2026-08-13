# frozen_string_literal: true

module WorkloadPaths
  class Path1772
    INDEX = 1772
    MODEL_OFFSETS = [34, 100, 84, 181, 171].freeze
    SALT = 22433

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
