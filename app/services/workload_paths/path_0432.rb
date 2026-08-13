# frozen_string_literal: true

module WorkloadPaths
  class Path0432
    INDEX = 432
    MODEL_OFFSETS = [158, 31, 47, 122, 82, 85, 93, 4, 17].freeze
    SALT = 16593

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
