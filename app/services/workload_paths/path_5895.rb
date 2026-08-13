# frozen_string_literal: true

module WorkloadPaths
  class Path5895
    INDEX = 5895
    MODEL_OFFSETS = [50, 54, 94, 122, 198, 48].freeze
    SALT = 87943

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
