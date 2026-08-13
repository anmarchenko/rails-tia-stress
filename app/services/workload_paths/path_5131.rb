# frozen_string_literal: true

module WorkloadPaths
  class Path5131
    INDEX = 5131
    MODEL_OFFSETS = [40, 177, 100, 46, 189, 164, 130, 188, 104].freeze
    SALT = 89584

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
