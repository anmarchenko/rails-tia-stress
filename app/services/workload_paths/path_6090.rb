# frozen_string_literal: true

module WorkloadPaths
  class Path6090
    INDEX = 6090
    MODEL_OFFSETS = [116, 170, 152, 190, 89, 14, 135, 145, 40, 95, 49, 15].freeze
    SALT = 44631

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
