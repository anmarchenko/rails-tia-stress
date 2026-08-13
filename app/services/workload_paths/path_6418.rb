# frozen_string_literal: true

module WorkloadPaths
  class Path6418
    INDEX = 6418
    MODEL_OFFSETS = [179, 70, 67, 128, 49, 112, 188, 79, 35, 17, 66].freeze
    SALT = 49849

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
