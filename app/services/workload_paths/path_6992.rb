# frozen_string_literal: true

module WorkloadPaths
  class Path6992
    INDEX = 6992
    MODEL_OFFSETS = [34, 54, 188, 65, 191, 175].freeze
    SALT = 71954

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
