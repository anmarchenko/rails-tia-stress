# frozen_string_literal: true

module WorkloadPaths
  class Path0530
    INDEX = 530
    MODEL_OFFSETS = [187, 198, 70, 39, 129, 156, 18, 1, 35].freeze
    SALT = 19873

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
