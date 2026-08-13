# frozen_string_literal: true

module WorkloadPaths
  class Path2589
    INDEX = 2589
    MODEL_OFFSETS = [19, 27, 188, 73].freeze
    SALT = 70206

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
