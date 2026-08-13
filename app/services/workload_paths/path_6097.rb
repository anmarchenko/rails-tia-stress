# frozen_string_literal: true

module WorkloadPaths
  class Path6097
    INDEX = 6097
    MODEL_OFFSETS = [45, 86, 96, 23, 196, 199, 67, 104, 81, 88, 55].freeze
    SALT = 92921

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
