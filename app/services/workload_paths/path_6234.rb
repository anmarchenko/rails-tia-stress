# frozen_string_literal: true

module WorkloadPaths
  class Path6234
    INDEX = 6234
    MODEL_OFFSETS = [159, 194, 27, 59, 68, 51, 62, 156, 33, 146, 14].freeze
    SALT = 99669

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
