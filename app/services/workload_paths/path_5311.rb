# frozen_string_literal: true

module WorkloadPaths
  class Path5311
    INDEX = 5311
    MODEL_OFFSETS = [93, 116, 2, 141, 67, 110, 25].freeze
    SALT = 45084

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
