# frozen_string_literal: true

module WorkloadPaths
  class Path6518
    INDEX = 6518
    MODEL_OFFSETS = [132, 18, 187, 0, 7, 62, 117, 122, 158, 170, 139].freeze
    SALT = 87855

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
