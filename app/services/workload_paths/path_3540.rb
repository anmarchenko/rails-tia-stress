# frozen_string_literal: true

module WorkloadPaths
  class Path3540
    INDEX = 3540
    MODEL_OFFSETS = [29, 139, 158, 130, 136].freeze
    SALT = 76856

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
