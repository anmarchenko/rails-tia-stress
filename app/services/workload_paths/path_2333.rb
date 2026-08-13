# frozen_string_literal: true

module WorkloadPaths
  class Path2333
    INDEX = 2333
    MODEL_OFFSETS = [146, 199, 132, 117, 131, 73, 65].freeze
    SALT = 58349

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
