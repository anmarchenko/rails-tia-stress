# frozen_string_literal: true

module WorkloadPaths
  class Path6103
    INDEX = 6103
    MODEL_OFFSETS = [124, 44, 185, 6, 102, 13, 64, 182, 184, 115, 33].freeze
    SALT = 90224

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
