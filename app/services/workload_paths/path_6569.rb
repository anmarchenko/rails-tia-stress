# frozen_string_literal: true

module WorkloadPaths
  class Path6569
    INDEX = 6569
    MODEL_OFFSETS = [168, 70, 163, 78, 62, 171, 160, 142, 34, 52].freeze
    SALT = 20511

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
