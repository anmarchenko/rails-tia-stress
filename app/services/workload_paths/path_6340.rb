# frozen_string_literal: true

module WorkloadPaths
  class Path6340
    INDEX = 6340
    MODEL_OFFSETS = [145, 139, 41, 1, 156, 14, 16, 35, 175, 10].freeze
    SALT = 38899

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
