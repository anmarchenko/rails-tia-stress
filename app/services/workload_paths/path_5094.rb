# frozen_string_literal: true

module WorkloadPaths
  class Path5094
    INDEX = 5094
    MODEL_OFFSETS = [132, 123, 93, 182, 29, 110, 198, 179].freeze
    SALT = 58442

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
