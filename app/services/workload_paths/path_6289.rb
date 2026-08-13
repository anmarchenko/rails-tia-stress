# frozen_string_literal: true

module WorkloadPaths
  class Path6289
    INDEX = 6289
    MODEL_OFFSETS = [122, 175, 17, 88, 25, 31, 152, 52].freeze
    SALT = 79382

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
