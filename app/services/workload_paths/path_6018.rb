# frozen_string_literal: true

module WorkloadPaths
  class Path6018
    INDEX = 6018
    MODEL_OFFSETS = [30, 138, 89, 146, 8, 126, 80, 153, 192, 170, 142, 17].freeze
    SALT = 63611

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
