# frozen_string_literal: true

module WorkloadPaths
  class Path5081
    INDEX = 5081
    MODEL_OFFSETS = [25, 132, 147, 73, 149, 91, 168, 187, 1, 190, 80].freeze
    SALT = 44807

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
