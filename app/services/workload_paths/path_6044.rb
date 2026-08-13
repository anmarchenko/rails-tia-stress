# frozen_string_literal: true

module WorkloadPaths
  class Path6044
    INDEX = 6044
    MODEL_OFFSETS = [69, 83, 57, 33, 43, 148, 143, 73, 16, 139].freeze
    SALT = 87766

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
