# frozen_string_literal: true

module WorkloadPaths
  class Path6095
    INDEX = 6095
    MODEL_OFFSETS = [52, 13, 159, 94, 65, 192].freeze
    SALT = 32865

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
