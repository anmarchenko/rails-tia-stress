# frozen_string_literal: true

module WorkloadPaths
  class Path6325
    INDEX = 6325
    MODEL_OFFSETS = [103, 124, 30, 47, 35, 156, 134, 23, 114, 5].freeze
    SALT = 77696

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
