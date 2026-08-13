# frozen_string_literal: true

module WorkloadPaths
  class Path3096
    INDEX = 3096
    MODEL_OFFSETS = [95, 198, 113, 132, 21].freeze
    SALT = 60174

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
