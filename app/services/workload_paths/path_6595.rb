# frozen_string_literal: true

module WorkloadPaths
  class Path6595
    INDEX = 6595
    MODEL_OFFSETS = [40, 164, 169, 156, 36, 64, 98, 135, 194, 119, 80].freeze
    SALT = 47968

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
