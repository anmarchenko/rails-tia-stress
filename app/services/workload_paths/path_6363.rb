# frozen_string_literal: true

module WorkloadPaths
  class Path6363
    INDEX = 6363
    MODEL_OFFSETS = [198, 41, 60, 84, 18, 162, 170, 125, 135, 62, 49].freeze
    SALT = 76363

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
