# frozen_string_literal: true

module WorkloadPaths
  class Path6541
    INDEX = 6541
    MODEL_OFFSETS = [119, 130, 114, 90, 75, 149, 140, 153, 146].freeze
    SALT = 33542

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
