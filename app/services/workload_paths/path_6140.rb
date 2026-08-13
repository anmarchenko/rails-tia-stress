# frozen_string_literal: true

module WorkloadPaths
  class Path6140
    INDEX = 6140
    MODEL_OFFSETS = [193, 115, 122, 146, 107, 28, 139, 168, 82].freeze
    SALT = 72012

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
